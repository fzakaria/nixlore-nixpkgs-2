From: "tssm" <tssm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-remote: disable tests
Date: Tue, 12 Jul 2022 08:02:16 +0000
Message-ID: <181190.c1181447459@nixpkgs.nixlore.dev>
In-Reply-To: <181190@nixpkgs.nixlore.dev>
References: <181190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181190#issuecomment-1181447459
X-GitHub-Login: tssm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, maybe it's a macOS only issue:
```
----------------------------- Captured stdout call -----------------------------
[!] Can't connect to: pytest_socket_20a44d4e-a32d-4e56-b024-9432907def1d

    The server (nvim) and client (nvr) have to use the same address.

    Server:

        Specify the server address when starting nvim:

        $ nvim --listen pytest_socket_20a44d4e-a32d-4e56-b024-9432907def1d

        Use `:echo v:servername` to verify the address.

        Alternatively, run nvr without arguments. It defaults to
        starting a new nvim process with the server name set to
        "/tmp/nvimsocket".

        Security: When using an Unix domain socket, that socket should
        have proper permissions so that it is only accessible by your
        user.

    Client:

        Expose $NVIM_LISTEN_ADDRESS (obsolete in nvim but still
        supported by nvr) to the environment before using nvr or use
        its --servername option. If neither is given, nvr assumes
        "/tmp/nvimsocket".

        $ NVIM_LISTEN_ADDRESS=pytest_socket_20a44d4e-a32d-4e56-b024-9432907def1d nvr file1 file2
        $ nvr --servername pytest_socket_20a44d4e-a32d-4e56-b024-9432907def1d file1 file2
        $ nvr --servername 127.0.0.1:6789 file1 file2

    Use -s to suppress this message.

----------------------------- Captured stderr call -----------------------------
Error detected while processing function <SNR>14_LoadRemotePlugins[5]..<SNR>14_GetManifest[1]..<SNR>14_GetManifestPath:
line   10:
E739: Cannot create directory /homeless-shelter: read-only file system
```
When `HOME` is set to `TMPDIR` the last part is not shown, but it still with `Can't connect to: pytest_socket_20a44d4e-a32d-4e56-b024-9432907def1d` (as the already disabled tests do)

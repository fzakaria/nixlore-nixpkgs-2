From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkexec crashes when used in FHS environment
Date: Sun, 25 Dec 2022 20:10:13 +0000
Message-ID: <205082.c1364732897@nixpkgs.nixlore.dev>
In-Reply-To: <205082@nixpkgs.nixlore.dev>
References: <205082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205082#issuecomment-1364732897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it and am unable to reproduce with GNOME and VSCodium:

1. Created and opened a file:

    ```bash
    touch /tmp/test
    sudo chown root:root /tmp/test
    codium /tmp/test
    ```
2. Trying to save file shows “Failed to save 'test': Insufficient permissions. Select 'Retry as Sudo' to retry as superuser.”
3. Clicking “Retry as Sudo” shows polkit promt for `/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash`
4. File is successfully updated.

---

I can reproduce the inability to save the file if I change the ownership to something `root` cannot write to, e.g. `wwwrun:wwwrun`:

4. After authenticating to run the request, VSCodium shows
    ```
    Failed to save 'test': Command failed: cd "/home/jtojnar/Projects/nixpkgs"; "/run/wrappers/bin/pkexec" --disable-internal-agent /nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash -c "echo SUDOPROMPT; \"/nix/store/j9znrxwq9lpk1smkgyrm3qim6shsyn0y-vscodium-1.74.1.22349/lib/vscode/bin/codium\" --file-write \"/home/jtojnar/.config/VSCodium/code-elevated-D0nnd3S0\" \"/tmp/test\""
    Error using --file-write: EACCES: permission denied, open '/tmp/test'
    ```

But that is expected and would fail with `sudo sh -c "echo foo > /tmp/test"` as well.

I am unable to reproduce the crash.

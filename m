From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.0.30 -> 8.0.33-53.BETA
Date: Mon, 03 May 2021 18:10:46 +0000
Message-ID: <121378.c831435420@nixpkgs.nixlore.dev>
In-Reply-To: <121378@nixpkgs.nixlore.dev>
References: <121378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121378#issuecomment-831435420
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't get browser integration to work (maybe I'm missing something that needs doing?), and the keyring helper crashes when run directly (that seems intentional):
>
> ```
> WARN  2021-05-01T12:32:24.676 main(ThreadId(1)) [1P:foundation/op-linux/src/bin/keyring_helper.rs:163] failed to verify parent binary name, aborting
> ```
>
> It appears the idea is for 1password to start it, but that fails too.
>
> ```
> WARN  2021-05-01T12:56:04.132 op_executor:invocation_loop(ThreadId(9)) [1P:foundation/op-linux/src/kernel_keyring.rs:684] failed to initialize keyring helper, its functionality will be unavailable: Spawning(Os { code: 2, kind: NotFound, message: "No such file or directory" })
> ```
Thanks for testing this! I hadn't got around to it yet. It seems that it wants to find the helper in the Electron library directory:
```
pid 98058] execve("/nix/store/1ilm922l62npx1gn6m85nq4w00l26369-electron-11.4.3/lib/1Password-KeyringHelper", ["/nix/store/1ilm922l62npx1gn6m85n"...], 0x29656a599180 /* 80 vars */ <unfinished ...>
```
@savannidgerinel do you have any hints on how we can nudge 1Password to execute `1Password-KeyringHelper` from a different directory? I added the directory to the path
```
    makeWrapper "${electron_11}/bin/electron" "$out/bin/${pname}" \
      --add-flags "$out/share/${pname}/resources/app.asar" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
      --prefix PATH : "${placeholder "out"}/share/${pname}"

```
But that doesn't seem to help.

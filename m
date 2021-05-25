From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Tue, 25 May 2021 12:34:52 +0000
Message-ID: <124057.rc638745295@nixpkgs.nixlore.dev>
In-Reply-To: <124057.rc637452652@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev> <124057.rc637452652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#discussion_r638745295
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontWrapGApps = true; # non-standard location, need to wrap the executables manually
> +
> +    postFixup = ''
> +      sed -i 's#/usr/bin/pkexec#pkexec\x00\x00\x00\x00\x00\x00\x00\x00\x00#g' "$out/${primaryBinary}"

@jtojnar Another strategy might be to optionally disable the `LD_PRELOAD` for subprocesses, so that it is e.g. only active for the `sublime_text` process but not for started `git` or `gksudo` processes (`gksudo` also segfaults for me when `LD_PRELOAD` is active).

For example, this modification to `libredirect.c` worked for me to make the sublime+gksudo workflow work:

```c
int posix_spawnp(pid_t * pid, const char * file,
// ...
    if (!string_endswith(file, ".sublime_text-wrapped")) {
        unsetenv("LD_PRELOAD");
    }
```

We could add an environment variable that controls wihch binaries (like `.sublime_text-wrapped`) have this active, or generate an application-specific `libredirect.c` to insert such custom logic.

What do you think?

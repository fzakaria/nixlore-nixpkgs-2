From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-colors: init at 3.0.1
Date: Tue, 20 Jul 2021 13:15:37 +0000
Message-ID: <129972.rc673111523@nixpkgs.nixlore.dev>
In-Reply-To: <129972.rc669209836@nixpkgs.nixlore.dev>
References: <129972@nixpkgs.nixlore.dev> <129972.rc669209836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129972#discussion_r673111523
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-colors/default.nix b/pkgs/applications/misc/terminal-colors/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ''
> +      sed -r -i "3s/([0-9.]+)/$pname - \1\\n/" ./$pname
> +    ''
> +    # Upstream shebang uses /usr/bin/env, which is not present in Nix
> +    # sandbox, so we need to patch it before running help2man, otherwise
> +    # it would fail with "no such file or directory".
> +    + ''
> +      patchShebangs .

```
    # Upstream shebang of "terminal-colors" python script uses
    # /usr/bin/env, which is not present in Nix sandbox, so we need to
    # patch it before running help2man, otherwise it would fail with "no
    # such file or directory".
```

I think this is quite specific about what is being patched and why.

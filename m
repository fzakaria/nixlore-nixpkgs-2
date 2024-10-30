From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonfire-nvr: init at 0.7.6
Date: Wed, 30 Oct 2024 22:27:14 +0000
Message-ID: <243261.rc1823526331@nixpkgs.nixlore.dev>
In-Reply-To: <243261.rc1434611593@nixpkgs.nixlore.dev>
References: <243261@nixpkgs.nixlore.dev> <243261.rc1434611593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243261#discussion_r1823526331
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/moonfire-nvr/default.nix b/pkgs/misc/moonfire-nvr/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  buildInputs = [
> +    ncurses
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/ui
> +    ln -s ${ui} $out/lib/ui

Same problem. This seems wrong to me as well.

@gaelreyrol Can you clarify if this symlink was intended?

```
/nix/store/c0v8rfg69c042ck81vbmfhqgmlsbp2jd-moonfire-nvr-0.7.7/lib/ui/n9c8ijzh0ndgp6s5h88ix41wfhfxycpz-moonfire-nvr-ui-0.7.7 -> /nix/store/n9c8ijzh0ndgp6s5h88ix41wfhfxycpz-moonfire-nvr-ui-0.7.7/
```

Shouldn't it be

```
/nix/store/c0v8rfg69c042ck81vbmfhqgmlsbp2jd-moonfire-nvr-0.7.7/lib/ui -> /nix/store/n9c8ijzh0ndgp6s5h88ix41wfhfxycpz-moonfire-nvr-ui-0.7.7/
```

?

Because the path is not stable across updates, it makes it impossible to write a config or NixOS service for it.

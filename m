From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Fri, 22 Apr 2022 09:36:41 +0000
Message-ID: <169682.rc855987126@nixpkgs.nixlore.dev>
In-Reply-To: <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r855987126
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [ libusb ];
> +
> +  meta = with lib; {
> +    homepage = "https://developers.yubico.com/yubihsm-connector/";
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    license = licenses.apsl20;
> +    platforms = platforms.unix;

```suggestion
```

I'd just remove this and leave the buildGoModules default pulled from go

I only put platforms when it's more restrictive than that

Might be worth testing this on mac? or just putting platform as linux?
Or we could leave it as is until a mac user raises an issue?

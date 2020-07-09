From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pounce: 1.1 -> 1.3p1
Date: Thu, 09 Jul 2020 06:56:54 +0000
Message-ID: <92726.rc452002938@nixpkgs.nixlore.dev>
In-Reply-To: <92726.patch.81956d3859ec@nixpkgs.nixlore.dev>
References: <92726@nixpkgs.nixlore.dev> <92726.patch.81956d3859ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92726#discussion_r452002938
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
> @@ -1,23 +1,20 @@
> [...]
> -    sha256 = "07iyh6ikrlf7y57k462jcr00db6aijk9b2s7n7l7i49hk7kmm6wq";
> +    sha256 = "1ab4pz7gyvlms00hcarcmsljkn0whwqxfck8b343l4riai2rj9xv";
>    };
>  
> -  buildInputs = [ libressl ];
> -
> -  configurePhase = "ln -s Linux.mk config.mk";
> +  buildInputs = [ libressl pkg-config ];

`pkg-config` should go into `nativeBuildInputs`.

```suggestion
    nativeBuildInputs = [ pkg-config ];
  
    buildInputs = [ libressl ];
```

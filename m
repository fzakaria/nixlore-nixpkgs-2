From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retry: init at 1.04
Date: Tue, 18 May 2021 06:35:27 +0000
Message-ID: <123413.rc634084542@nixpkgs.nixlore.dev>
In-Reply-To: <123413.patch.30d19f22e2be@nixpkgs.nixlore.dev>
References: <123413@nixpkgs.nixlore.dev> <123413.patch.30d19f22e2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123413#discussion_r634084542
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/retry/default.nix b/pkgs/tools/system/retry/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    version = "1.04";
> +
> +    buildInputs = [ libtool automake autoconf which txt2man ];
> +
> +    src = fetchFromGitHub {
> +        owner = "minfrin";
> +        repo = "retry";
> +        rev = "f6f1acd4b235e96dd9cb11263fb181ec44c3ece9";

```suggestion
        rev = "v${version}";
```
The commit pulling from should usually be the commit, under which the version was released. 
I haven't checked if they're the same commit here, but the version is always preferred.

From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: init at 0.6.0
Date: Fri, 24 Jul 2020 14:04:56 +0000
Message-ID: <93703.rc460073248@nixpkgs.nixlore.dev>
In-Reply-To: <93703.patch.c4734905247b@nixpkgs.nixlore.dev>
References: <93703@nixpkgs.nixlore.dev> <93703.patch.c4734905247b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93703#discussion_r460073248
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ cmake ];
> +
> +  meta = {
> +    homepage = "https://osqp.org";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.taktoa ];
> +    platforms = lib.platforms.linux;
> +    description = "A quadratic programming solver using operator splitting";

```suggestion
  meta = with lib; {
    description = "A quadratic programming solver using operator splitting";
    homepage = "https://osqp.org";
    license = licenses.asl20;
    maintainers = with maintainers; [ taktoa ];
    platforms = platforms.linux;
```

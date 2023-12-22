From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 11:34:42 +0000
Message-ID: <251687.rc1434982671@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434982671
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/0002-don-t-ignore-config-s-httpAddress.patch b/pkgs/by-name/cr/cryptpad/0002-don-t-ignore-config-s-httpAddress.patch
> @@ -0,0 +1,46 @@
> [...]
> +--- a/lib/http-worker.js
> ++++ b/lib/http-worker.js
> +@@ -599,9 +599,9 @@ app.use(function (err, req, res /*, next*/) {
> + var server = Http.createServer(app);
> +
> + nThen(function (w) {
> +-    server.listen(Env.httpPort, w());
> ++    server.listen(Env.httpPort, Env.httpAddress, w());

I believe this is fixed in Cryptpad 5.6.0. I think it's the other patch about `httpSafePort` in `env.js` that should be applied as per https://github.com/cryptpad/cryptpad/pull/1212

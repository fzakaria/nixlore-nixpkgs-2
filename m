From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-ffi: init at 0.9.2 and make possible to build Apache mod_tls with it
Date: Mon, 27 Mar 2023 07:05:15 +0000
Message-ID: <213168.rc1148867158@nixpkgs.nixlore.dev>
In-Reply-To: <213168.rc1148652418@nixpkgs.nixlore.dev>
References: <213168@nixpkgs.nixlore.dev> <213168.rc1148652418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213168#discussion_r1148867158
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -2,6 +2,7 @@
>  , nixosTests
>  , proxySupport ? true
>  , sslSupport ? true, openssl
> +, tlsSupport ? false, rustls-ffi, Foundation

Well it's the name of Apache module: https://httpd.apache.org/docs/2.4/mod/mod_tls.html

I have used this name to be consistent with what we currently have. Maybe something like `modTlsSupport` would be clearer?

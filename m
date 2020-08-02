From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: init at 0.5.2
Date: Sun, 02 Aug 2020 15:44:04 +0000
Message-ID: <94462.rc464092668@nixpkgs.nixlore.dev>
In-Reply-To: <94462.rc464046041@nixpkgs.nixlore.dev>
References: <94462@nixpkgs.nixlore.dev> <94462.rc464046041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94462#discussion_r464092668
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/kopia/default.nix b/pkgs/tools/backup/kopia/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorSha256 = "11az7zgwzbcx4dknwqiwmdbrbkdzhpwzqnyk8vw9mkbda0xaif3k";
> +  subPackages = [ "." ];
> +
> +  postConfigure = ''
> +    # make 'vendor' writable
> +    cp -L -r vendor tmp-vendor
> +    rm -rf vendor
> +    mv tmp-vendor vendor

It's a symlink pointing to the nix store. I should make the comment clearer.

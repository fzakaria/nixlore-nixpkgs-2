From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Fri, 11 Mar 2022 08:35:47 +0000
Message-ID: <161801.rc824494483@nixpkgs.nixlore.dev>
In-Reply-To: <161801@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r824494483
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/skip-installing-bundled-gems-2.7.patch b/pkgs/development/interpreters/ruby/skip-installing-bundled-gems-2.7.patch
> @@ -0,0 +1,25 @@
> [...]
> +diff --git a/tool/rbinstall.rb b/tool/rbinstall.rb
> +index 060390626f..bce2466597 100755
> +--- a/tool/rbinstall.rb
> ++++ b/tool/rbinstall.rb
> +@@ -863,6 +863,8 @@ def install_default_gem(dir, srcdir)
> + end
> +
> + install?(:ext, :comm, :gem, :'bundled-gems') do

Could we set some flag to skip the installation of bundled gems instead of doing this patch? I am thinking in terms of long term maintenance, since each patch we add means that there is a possibility that in the future the patch will fail to apply and someone will have to go there and update the patches.

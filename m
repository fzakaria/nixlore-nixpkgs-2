From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: fix 5.0.5 dependencies
Date: Tue, 04 Jul 2023 08:51:05 +0000
Message-ID: <239518.rc1251713001@nixpkgs.nixlore.dev>
In-Reply-To: <239518.patch.cd4ed3823bc6@nixpkgs.nixlore.dev>
References: <239518@nixpkgs.nixlore.dev> <239518.patch.cd4ed3823bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239518#discussion_r1251713001
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
> @@ -1,27 +1,29 @@
> [...]
>  gem 'rubyzip', '~> 2.3.0'
> -
> -#  Ruby Standard Gems
> -gem 'csv', '~> 3.2.6'
> -gem 'net-imap', '~> 0.3.4'
> -gem 'net-pop', '~> 0.1.2'
> -gem 'net-smtp', '~> 0.3.3'
> -gem 'rexml', require: false if Gem.ruby_version >= Gem::Version.new('3.0')

@bjornfor this is the line that caused the original issue. If we generate the deps from Gemfile using ruby 3.x that gem is not included in the deps and we get the error.

The rest of the deps are manually reset to the exact versions in 5.0.5.

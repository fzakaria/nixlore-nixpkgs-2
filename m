From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Sat, 01 Aug 2020 07:11:28 +0000
Message-ID: <94345.c667486283@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-667486283
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean installing chruby-fish means chruby is also added

On July 31, 2020 11:09:10 PM GMT+03:00, TANIGUCHI Kohei <notifications@github.com> wrote:
>@cohei commented on this pull request.
>
>
>
>> +  pname = "chruby-fish";
>+
>+  version = "0.8.2";
>+
>+  src = fetchFromGitHub {
>+    owner = "JeanMertz";
>+    repo = "chruby-fish";
>+    rev = "v${version}";
>+    sha256 = "15q0ywsn9pcypbpvlq0wb41x4igxm9bsvhg9a05dqw1n437qjhyb";
>+  };
>+
>+  installFlags = [ "PREFIX=$(out)" ];
>+
>+  meta = {
>+    description = "Thin wrapper around chruby to make it work with the Fish shell";
>+    homepage = "https://github.com/JeanMertz/chruby-fish";
>
>You mean something like installing both chruby and fish automatically enables chruby-fish? I don't know how to achieve that...
>
>With curent implementation, we can at least use chruby-fish without wrapping by
>
>1. `nix-env --install fish chruby chruby-fish`
>1. write some config like [here](https://github.com/cohei/dotfiles/blob/cf1d6cb9a20633e4646cbc983e63283d108cedf8/home/.config/fish/config.fish#L29-L31)
>
>
>
>--
>You are receiving this because you commented.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/94345#discussion_r463812231

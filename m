From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nokogiri build failure when building ruby+rails environment
Date: Tue, 18 Jul 2023 01:25:02 +0000
Message-ID: <190084.c1639135264@nixpkgs.nixlore.dev>
In-Reply-To: <190084@nixpkgs.nixlore.dev>
References: <190084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190084#issuecomment-1639135264
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was under the impression that setting `BUNDLE_FORCE_RUBY_PLATFORM=true` would be sufficient.
> 
> Anyway, I made the following change:
> 
> ```diff
> diff --git a/Gemfile.lock b/Gemfile.lock
> index 061ab41..ca24938 100644
> --- a/Gemfile.lock
> +++ b/Gemfile.lock
> @@ -14,7 +14,7 @@ GEM
>      eventmachine (1.2.7)
>      ffi (1.15.5)
>      forwardable-extended (2.6.0)
> -    google-protobuf (3.23.3-x86_64-linux)
> +    google-protobuf (3.23.3)
>      html-proofer (4.4.3)
>        addressable (~> 2.3)
>        mercenary (~> 0.3)
> @@ -59,7 +59,7 @@ GEM
>        rb-fsevent (~> 0.10, >= 0.10.3)
>        rb-inotify (~> 0.9, >= 0.9.10)
>      mercenary (0.4.0)
> -    nokogiri (1.15.2-x86_64-linux)
> +    nokogiri (1.15.2)
>        racc (~> 1.4)
>      parallel (1.23.0)
>      pathutil (0.16.2)
> @@ -87,7 +87,7 @@ GEM
>      zeitwerk (2.6.8)
> 
>  PLATFORMS
> -  x86_64-linux
> +  ruby
> 
>  DEPENDENCIES
>    RbST
> ```
> 
> The I ran
> 
> ```
> BUNDLE_FORCE_RUBY_PLATFORM=true nix run 'nixpkgs#bundix'
> ```
> 
> But still getting the same error.

BUNDLE_FORCE_RUBY_PLATFORM=true didn't work for me in the past

your diff looks correct ( assuming there are no more platform specific gems in lock ) also have a look at Gemfile

if that doesn't help, and if your Gemfile and Gemfile.lock are not sensitive, you can upload them somewhere I can give it a try.

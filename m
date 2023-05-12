From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Fri, 12 May 2023 14:54:37 +0000
Message-ID: <227666.rc1192481130@nixpkgs.nixlore.dev>
In-Reply-To: <227666.rc1189133178@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev> <227666.rc1189133178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#discussion_r1192481130
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/mkrepo.sh b/pkgs/development/mobile/androidenv/mkrepo.sh
> @@ -6,14 +6,16 @@ set -e
>  pushd "$(dirname "$0")" &>/dev/null || exit 1
>  
>  echo "Writing repo.json" >&2
> -ruby mkrepo.rb \
> +REPO_JSON="$(cat ./repo.json)"
> +echo $REPO_JSON | ruby mkrepo.rb \

I have two reasons to not doing it:
 - I'm not the creator of `mkrepo.sh`, or `mkrepo.rb` files, but as far as I understand from their implementation, there's an abstraction is going on. The `mkrepo.rb` is supposed to be agnostic about the where the input is coming from and where the output is going to.
 - My second reason is that I already tried that, and I tried it again after your suggestion, but without success! This is my code
 ```ruby
  input_json = ""
  if File.file? 'repo.json'
    $stderr.write('yes')
  end
  File.foreach('repo.json') { |line|
      input_json += line
  }
  $stderr.write(input_json)
 ```
Its output is just
```console
yes%
```
so `input_json` is empty! Even that `File.foreach` is supposed to be okay with very long files. I have no clue why it's not working! Ruby is not the language that I work with everyday, so maybe I missed something! @numinit I noticed you are much more experienced than me with Ruby. Do you have any idea?

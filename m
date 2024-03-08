From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize "Mavenization" for all Gradle Builds
Date: Fri, 08 Mar 2024 07:48:56 +0000
Message-ID: <151524.c1985207742@nixpkgs.nixlore.dev>
In-Reply-To: <151524@nixpkgs.nixlore.dev>
References: <151524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151524#issuecomment-1985207742
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I also don't like the perl script, but I see the sense in build speedup of using something different than just bash, 
here is a variation in awk I wrote: ```awk -F/ '{gsub(/[0-9a-f]{30,40}/, "", $0); gsub(/\./, "/", $1); printf "install -Dm444 %s $out/%s/%s/%s/%s\n", $0, $1, $2, $3, $NF}'```

Test it with 
```
$ echo "com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar" | \
awk -F/ '{gsub(/[0-9a-f]{30,40}/, "", $0); gsub(/\./, "/", $1); printf "install -Dm444 %s $out/%s/%s/%s/%s\n", $0, $1, $2, $3, $NF}'

expected result: 
install -Dm444 com/squareup/okio okio 1.13.0  okio-1.13.0.jar $out/com/squareup/okio/okio/1.13.0/okio-1.13.0.jar
```

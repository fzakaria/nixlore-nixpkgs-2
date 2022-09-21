From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 06:27:37 +0000
Message-ID: <192041.rc976081624@nixpkgs.nixlore.dev>
In-Reply-To: <192041.rc975797512@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.rc975797512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r976081624
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/update.py b/pkgs/tools/games/minecraft/optifine/update.py
> @@ -0,0 +1,63 @@
> [...]
> +print('Looking up `https://optifine.net/downloads` for versions.')
> +sess = requests.session()
> +page = sess.get('https://optifine.net/downloads')
> +tree = html.fromstring(page.content)
> +
> +# parse and extract main jar file names
> +href = tree.xpath('//tr[@class="downloadLine downloadLineMain"]/td[@class="colMirror"]/a/@href')
> +prog = re.compile('(OptiFine_)([0-9.]*)(.*)\.jar')

Ha! No, it's just that I don't really know what to call a "[regular expression object](https://docs.python.org/3/library/re.html#re-objects)", so I just named the variable `prog` as in "program". I have changed it to `expr` so hopefully it makes a little more sense.

From: "IanLuo" <IanLuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Mon, 31 Jul 2023 15:54:13 +0000
Message-ID: <243448.c1658656858@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1658656858
X-GitHub-Login: IanLuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should patch the 2 `artifacts_dir` variables in podhelper.rb to use the environment variable? Would that work?
> 
> ```ruby
> artifacts_dir = File.join(ENV['FLUTTER_CACHE_DIR'], 'artifacts', 'engine')
> ```

I'm not sure if it's a good idea to patch the code to podhelper.rb,  just don't know if there's other place still trying to find fro the original artifact location, but at least it should fix the current error.

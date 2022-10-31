From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 09:40:54 +0000
Message-ID: <198113.c1296836954@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1296836954
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well crap, why did I miss this, sorry :facepalm: 

> Usually you get a warning in deployment and in docs about it, and if you didn't pay attention and deployed something to production with default credentials - it's your problem.

People turned tons of IoT devices into a botnet by using default credentials in the past, e.g. https://en.wikipedia.org/wiki/Mirai_(malware)
To me that's a clear indicator that if default credentials exist, people **will** forget to change those.

> I know that this is not the best practice, but my first priority is getting stuff done

If you don't care about secret management, you can still do `services.grafana.settings.security.admin_password = "foobar";`. Yes, it'll land in the Nix store, but it's still better than using credentials you can look up in the Internet.

> the former doesn't require any involvement from the end user

well, we **should** involve the end-user: in the end they should alter the default credentials :upside_down_face: 

However: If somebody **actually** wants to set the default credentials (by declaring the options manually, no defaults exist anymore) I think that we should allow it rather than erroring out @SuperSandro2000

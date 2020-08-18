From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Maps doesn't load all assets
Date: Tue, 18 Aug 2020 12:11:40 +0000
Message-ID: <95704.c675440677@nixpkgs.nixlore.dev>
In-Reply-To: <95704@nixpkgs.nixlore.dev>
References: <95704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95704#issuecomment-675440677
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After re-testing I actually can find any real issues with the Maps app, I just misused it yesterday :facepalm:  

I did a bit of research and it seems as Nextcloud automatically places all compiled SCSS-stylesheets in `/var/lib/nextcloud/data/appdata_{instanceid}`[1] and this seems to be the expected behavior.

After reading through a few issues[2], it seems as the issue was fixed a few majors ago, it's just the log-message that's still there. Thus I think that this is a (now fixed) upstream bug and I'd therefore close this issue.

[1] https://github.com/nextcloud/server/blob/1762a409f954fd9a66e7572704ea9ba7813601b4/lib/private/Template/CSSResourceLocator.php#L148
[2] https://github.com/nextcloud/nextcloud-snap/issues/402#issuecomment-401586902, https://github.com/nextcloud/server/issues/10437#issuecomment-454579310

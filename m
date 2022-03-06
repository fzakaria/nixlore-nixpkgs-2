From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sun, 06 Mar 2022 14:05:01 +0000
Message-ID: <162063.c1059968874@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059968874
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> createolddir 0750 nginx nginx

Thanks! I screwed up the regex indeed...

>           -e "s/\(create \+[0-9]* *\|createolddir \+[0-9]* \+\) .*/\1 $user $group/" \
requires two spaces after mode to match (one for " \+" and one before .*)

Could you try the following replace?
```
      sed -e "s/\bsu\s.*/su $user $group/" \
          -e "s/\b\(create\s\+[0-9]*\s*\|createolddir\s\+[0-9]*\s\+\).*/\1$user $group/" \
          -e "1imissingok" -e "s/\bnomissingok\b//" \
          $out > /tmp/logrotate.conf
```

I've made it more robust all around: fixed the double-space requirement, and added anchors (the 'su' replace rule was a bit too broad in my opinion)

I'd also like to update the test so we print logrotate.conf in case of failure (so user can debug it more easily) but don't have time to update the patch right now, will push a fix tomorrow morning.

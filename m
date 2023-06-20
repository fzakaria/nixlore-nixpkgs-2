From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: remove spamassassin integration
Date: Tue, 20 Jun 2023 16:44:08 +0000
Message-ID: <236136.r1488574740@nixpkgs.nixlore.dev>
In-Reply-To: <236136@nixpkgs.nixlore.dev>
References: <236136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236136#pullrequestreview-1488574740
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Indeed I've never checked that code, I'm using `rspamd` as a `postfix`'s `smtpd_milters` and `non_smtpd_milters`, I've never used `spamassassin`.
If that may help others to mark a `public-inbox` mail as spam, I currently use:
```
curl -Ls https://<snip>/raw | sudo -u dovecot2 -g redis-rspamd rspamc learn_spam
curl -Ls https://<snip>/raw | sudo -u public-inbox public-inbox-learn rm --all
```

Reviewed-by: ju1m <ju1m@users.noreply.github.com>

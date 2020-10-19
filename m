From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix mailto-vulnerability
Date: Mon, 19 Oct 2020 19:45:02 +0000
Message-ID: <95758.r512103536@nixpkgs.nixlore.dev>
In-Reply-To: <95758@nixpkgs.nixlore.dev>
References: <95758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95758#pullrequestreview-512103536
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can reproduce the problem with chromium and the following config:

```
  environment.etc."xdg/mimeapps.list" = {
    text = ''
      [Default Applications]
      x-scheme-handler/mailto=thunderbird.desktop
    '';
  };
```

I didn't check applying this patch fixes the problem (that seems to require rebuilding chromium...), but it looks convincing.

It also breaks 'legitimate' use cases for adding attachments to emails, not only for filenames passed in via the mailto url, but also for those passed with '--attach' (since that just appends it to the mailto url AFAICS, https://gitlab.freedesktop.org/xdg/xdg-utils/-/blob/master/scripts/xdg-email.in#L372).

So we have to weigh breaking this feature against fixing the vulnerability (which is a bit far-fetched and requires user interaction) or doing nothing and leaving it to upstream to make the call.

I'd say it might be best to err on the safe side and apply this patch until we find a strong reason the feature is needed (or there is a decision upstream that we want to follow).

I looked around a bit and didn't find a CVE for this issue, btw.

Reviewed-by: raboof <raboof@users.noreply.github.com>

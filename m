From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 20:41:18 +0000
Message-ID: <136039.c939549241@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-939549241
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt ah good catch, this is probably a symptom of me copy/pasting too liberally and then modifying the script :sweat_smile: 

I ran the script as-is in that directory, like `./update.sh 0.1.1.978`. It sounds like this won't work as a `passthru.updateScript` until the issue in this comment is resolved

https://github.com/jdreaver/nixpkgs/blob/3b98f4851f256759851f864a5e39328f495640f9/pkgs/servers/prowlarr/update.sh#L36-L49

```
# N.B. Prowlarr is still in development, so
# https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest
# returns nothing. Instead, we require the release as an argument. Go
# to https://github.com/Prowlarr/Prowlarr/releases to see releases.
```

Do you happen to know a workaround? Should I remove this script as a `passthru.updateScript` for now?

From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Fri, 11 Aug 2023 15:54:14 +0000
Message-ID: <247618.c1675008884@nixpkgs.nixlore.dev>
In-Reply-To: <247618@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#issuecomment-1675008884
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out my issue can't explain why it works for you - I have to patch the pillow-version in pyproject.toml:

```
postPatch = ''
  substituteInPlace pyproject.toml \
    --replace 'pillow = "^9.4.0"' 'pillow = "*"'
'';
```

Probably works for them because the branch is based on an older master, and Pillow was updated in the last staging merge which was like (11/08/2023) two days ago. Maybe you can retest and add the fix if this is true? :) Kudos to K900 for the explanation :v:

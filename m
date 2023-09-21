From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 116.0.5845.179 -> 116.0.5845.187
Date: Thu, 21 Sep 2023 22:13:42 +0000
Message-ID: <254702.c1730368788@nixpkgs.nixlore.dev>
In-Reply-To: <254702@nixpkgs.nixlore.dev>
References: <254702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254702#issuecomment-1730368788
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you let me know how you determined this? My grepping of strings from libwebp does not find any matches in chromium, and it's the same method I've used to determine vendoring everywhere else. If it's wrong, that means we potentially have many more false negatives than just chromium!

```
$ grep -lr "no memory during frame initialization." $(nix path-info -r /nix/store/f4w82dxqh6s21icxmq05kfk9s4hva58j-chromium-117.0.5938.88)
/nix/store/fayvwihc12xywzgv4wnf0cy3gkawvzl6-libwebp-1.3.1/lib/libwebpdecoder.so.3.1.7
/nix/store/fayvwihc12xywzgv4wnf0cy3gkawvzl6-libwebp-1.3.1/lib/libwebp.so.7.1.7
```

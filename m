From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Tue, 16 Jun 2020 20:20:24 +0000
Message-ID: <89384.c644990994@nixpkgs.nixlore.dev>
In-Reply-To: <89384@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#issuecomment-644990994
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed while reviewing that I had the following warning:
```
juin 16 21:46:22 blitiri cryptpad[23293]: FRESH MODE ENABLED
juin 16 21:46:22 blitiri cryptpad[23293]:     m     m   mm   mmmmm  mm   m mmmmm  mm   m   mmm    m
juin 16 21:46:22 blitiri cryptpad[23293]:     #  #  #   ##   #   "# #"m  #   #    #"m  # m"   "   #
juin 16 21:46:22 blitiri cryptpad[23293]:     " #"# #  #  #  #mmmm" # #m #   #    # #m # #   mm   #
juin 16 21:46:22 blitiri cryptpad[23293]:      ## ##"  #mm#  #   "m #  # #   #    #  # # #    #
juin 16 21:46:22 blitiri cryptpad[23293]:      #   #  #    # #    " #   ## mm#mm  #   ##  "mmm"   #
juin 16 21:46:22 blitiri cryptpad[23293]: No 'httpSafeOrigin' provided.
juin 16 21:46:22 blitiri cryptpad[23293]: Your configuration probably isn't taking advantage of all of CryptPad's security features!
juin 16 21:46:22 blitiri cryptpad[23293]: This is acceptable for development, otherwise your users may be at risk.
juin 16 21:46:22 blitiri cryptpad[23293]: Serving sandboxed content via port 3001.
juin 16 21:46:22 blitiri cryptpad[23293]: This is probably not what you want for a production instance!
juin 16 21:46:22 blitiri cryptpad[23293]: Cryptpad is customizable, see customize.dist/readme.md for details
```

and yet I did provide 'httpSafeOrigin'.
i think this is fixed by https://github.com/xwiki-labs/cryptpad/commit/9b3013278bac5bb73be28cc4121bd56ab7a11e61
It looks like the warning is harmless.

It looks like cryptpad should be updated. (but not in this PR, I just mention this for potential reviewers).

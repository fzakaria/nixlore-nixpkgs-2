From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Sat, 29 Jan 2022 02:06:58 +0000
Message-ID: <157070.c1024807765@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1024807765
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think enforcing strictly defined ordering would just end up creating a worse problem than this solves. If multiple modules make use of this feature on the same option then what will happen is that the config will refuse to be evaluated with no way for the user to solve it when it would most likely be perfectly fine to apply the multiple functions in any order. The only case I can see where multiple uses of this feature could be a problem is if one module used it to add to an option but that would just be an unnecessary misuse of the feature. I think there is no good solution to the problem and it's best to just allow the functions to be applied in the order they appear.

From: "B4rc1" <B4rc1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix herbstluftwm session command with other desktop managers
Date: Thu, 30 Nov 2023 16:26:15 +0000
Message-ID: <237364.c1834107703@nixpkgs.nixlore.dev>
In-Reply-To: <237364@nixpkgs.nixlore.dev>
References: <237364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237364#issuecomment-1834107703
X-GitHub-Login: B4rc1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>but it breaks the standalone usage of herbstluftwm, because the xsession script quits immediately and therefore also kills the herbstluftwm background process. How can we support both?

I ran into this issue upon the release of 23.11, would https://github.com/NixOS/nixpkgs/pull/271198 work in your case?
I think it would since `waitPID` would be overwritten before waiting for it, could you please test it?

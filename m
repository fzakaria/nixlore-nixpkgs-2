From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: fix JAVA_HOME
Date: Wed, 09 Dec 2020 22:49:14 +0000
Message-ID: <106065.c742112493@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065#issuecomment-742112493
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't reproduce this issue, with a clean $HOME (no .minecraft) and no java on the system. And I confirm that it runs for me without JAVA_HOME set. Digging some more, I see that this was introduced in a8edf35af8, and from the commit log it looks like it was added to improve purity, not because it was needed.
For bonus, I tried to remove java from the PATH in the wrapper, and it fails to start unless I apply your change :)
So while I agree that your fix is valid, it would be nice to understand why only you seem to require it. Can you double check your environment? Are you using some kind of modding that might affect this?

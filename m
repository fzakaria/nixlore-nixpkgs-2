From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Mon, 21 Feb 2022 01:07:26 +0000
Message-ID: <147559.c1046374494@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559#issuecomment-1046374494
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation and the test!

Regarding the UID issue, I'm not totally comfortable with relying on "likely" behavior for security. The blog post you linked describes UID reuse as a performance optimization, rather than guaranteed behavior. In the documentation, the sentence after the one you quoted specifically notes reuse is not guaranteed: "Care should be taken that any processes running as part of a unit for which dynamic users/groups are enabled do not leave files or directories owned by these users/groups around, as a different unit might get the same UID/GID assigned later on, and thus gain access to these files or directories."

Turning this into an exploitable vulnerability requires a combination of several seemingly unlikely scenarios, but many attacks consist of methods of turning unlikely events into likely ones. Therefore, I don't feel comfortable approving this PR yet. Ideally we could find some solution to truly fix the problem, but at least I would like feedback from others on this issue.

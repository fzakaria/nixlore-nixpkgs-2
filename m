From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 101: subversion-1.9.12: 1 advisory [7.5]
Date: Sat, 24 Apr 2021 18:30:40 +0000
Message-ID: <120420.c826134914@nixpkgs.nixlore.dev>
In-Reply-To: <120420@nixpkgs.nixlore.dev>
References: <120420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120420#issuecomment-826134914
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without knowing the internals of the subversion source well, I don't think it's going to be particularly easy to patch. The location to add the nullptr check is easy enough to find, but it's unclear what the right action to take is when the null is detected. The 1.10.x patch in that case calls a function that doesn't exist in 1.9. Without learning more about the subversion internals I'd be afraid of turning a null pointer dereference into something much worse. Or throwing an error that basically just terminates the process anyway, which wouldn't make the situation a whole lot better.

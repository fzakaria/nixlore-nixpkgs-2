From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs shouldn't escape the dots
Date: Wed, 05 Apr 2023 02:39:10 +0000
Message-ID: <224661.c1496840744@nixpkgs.nixlore.dev>
In-Reply-To: <224661@nixpkgs.nixlore.dev>
References: <224661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224661#issuecomment-1496840744
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we added that escaping originally because the typography extension would collapse any sequence of `.` longer than 1 into an ellipsis. this may not be necessary any more, we haven't checked since

where specifically have you seen these errors? the commonmark 0.30 spec explicitly allows escaping `.` since it's a punctuation character (cf https://spec.commonmark.org/0.30/#example-12). if a renderer does not strip the `\` this should be considered a bug in the renderer (and if it's in nixos-render-docs, it definitely is a bug there too)

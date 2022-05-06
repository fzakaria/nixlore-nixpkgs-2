From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram should not move script files. instead, patch shebang lines
Date: Fri, 06 May 2022 09:36:12 +0000
Message-ID: <171689.c1119433800@nixpkgs.nixlore.dev>
In-Reply-To: <171689@nixpkgs.nixlore.dev>
References: <171689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171689#issuecomment-1119433800
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@milahu please don't spam a large group of contributors into a new discussion.

This solution has been brought up in the past as well. https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-302084888. The script cannot be used for OSX because you can't exec from interpreter to interpreter. A binary is needed, and that's OK.

You will need to create either a binary for every executable, or a standard one and load a configuration file where the path is added to the shebang. Here you can run into shebang line length limitations if you pass the path.

I prefer this solution and when I wrote https://github.com/NixOS/nixpkgs/pull/95569 I wanted it to be able to work with both methods.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ra-multiplex: init at 0.2.2
Date: Tue, 18 Jul 2023 11:37:02 +0000
Message-ID: <239157.c1640052124@nixpkgs.nixlore.dev>
In-Reply-To: <239157@nixpkgs.nixlore.dev>
References: <239157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239157#issuecomment-1640052124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > not sure if we should wrap rust-analyzer
> 
> I don't understand what you mean by this. Could you elaborate?

The tool requires rust-analyzer to be present in PATH https://github.com/pr2502/ra-multiplex#how-to-use

We can use wrapProgram to make sure that is always present in PATH and people don't need to configure that. see https://github.com/NixOS/nixpkgs/blob/684c17c429c42515bafb3ad775d2a710947f3d67/doc/languages-frameworks/ruby.section.md#packaging-executables-that-require-wrapping-packaging-executables-that-require-wrapping for an example

> Many of these issues could have CI fail (locally) instead of requiring a review roundtrip.

They would be, if they wouldn't cause hundreds and if not thousands of failures. By making sure new additions don't add new cases and updated packages slowly remove them we don't have a big bang where things are suddenly not working anymore or people need to do treewide changes in thousands of packages.

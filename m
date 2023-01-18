From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: 0.25.0 -> 0.26.1
Date: Wed, 18 Jan 2023 18:26:28 +0000
Message-ID: <209934.c1387522216@nixpkgs.nixlore.dev>
In-Reply-To: <209934@nixpkgs.nixlore.dev>
References: <209934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209934#issuecomment-1387522216
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, alrighty I've gone ahead and added a `-full` variant for the `openai` package. This now seems like the better course of action to me given that the optional dependencies are 1+ GB in size. 

Also, having now rebased on `master`, `openai-full` now fails to build due to one of the optional dependencies, `wandb`, having build issues. This seems like another good argument for your preference for a `-full` variant, as opposed to `openai` including optional dependencies by default, since when this kind of thing happens folks will still be able to use `openai` which is much less likely to have build issues due to not depending on many dependencies in `python3Packages` that often run into build issues.

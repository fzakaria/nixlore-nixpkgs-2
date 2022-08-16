From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Tue, 16 Aug 2022 20:19:42 +0000
Message-ID: <185234.c1217118368@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1217118368
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Yeah, sorry for being barely constructive there. 

You're absolutely right that we need to first define the things we talk about, and I think you did a great job carving out the concepts in question. Thank you for taking the time! I know this is painstaking work.

Carefully worked through your proposal again, and it fully makes sense to me now. Minor nits, hopefully helpful input:

- *definition* possibility 2, appears most intuitive, but I'm not fully convinced yet. Looking from the perspective of how to write prose in this terminology: We can "define a configuration value", but I'd rather "declare an option" instead of "define an option declaration", and as far as I can see there is no "definition of an option value", but maybe something like "the option value is set when/by..."
- config/option "sections": I know this is pre-existing. Why not call them *attributes*, as this is what they are? (I remember dimly it was slightly confusing when learning how NixOS modules work, many years ago.)
- known flaws: what you explained here must be very carefully explained in the manual, then it should be fine.
- config value vs. option value: I understand the distinction, but does it make a difference for the user? This appears like an implementation detail. I may be wrong here; maybe it's super confusing for people unfamiliar with pure lazy evaluation that setting config values never accesses existing config values but rather option values. I know for a fact it's important to make the distinction to explain how modules work (your elaboration greatly helped strengthen my own mental model), but I guess not that much how to write them.
- alternatives: config setting (what you define) and config value (what is passed on).
- result of evalModules: just "configuration". E.g. "... evaluates to a configuration that determines the entire system".

On using abbreviations: I think we should completely avoid them in reference prose, and always write "configuration", while using code tokens such as `config` as they are. Tokens are just symbols pointing to meaning encoded in programming language, they tend to be arbitrarily terse and obscure. Prose should, as you say in other words, use *widely* conventional language. Local idioms can be surprisingly steep barriers to entry.

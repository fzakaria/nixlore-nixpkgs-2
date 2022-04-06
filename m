From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Wed, 06 Apr 2022 18:45:26 +0000
Message-ID: <167397.r933930976@nixpkgs.nixlore.dev>
In-Reply-To: <167397@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#pullrequestreview-933930976
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice new feature, thank you for the implementation!

My major issue here is backward compatibility. Considering it is rather easy to support the old style booleans, I would rather have that implemented in place of a breaking change for code living outside of nixpkgs. (I did exactly the same mistake before, not blaming anyone here, trying to raise awareness instead).

A philosophical questions is: is this the right thing ? If you want to ignore missing dependencies on foo, you most probably want to avoid _finding_ any foo in the first place. I do not have any opinion, so this is just a question to avoid a semantics change later, if it turns out that the latter is the desired feature.

I am all in for this one, especially if you can address the above questions.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify RFC42 settings declarations using circular programs
Date: Tue, 02 Nov 2021 18:01:44 +0000
Message-ID: <144216.c957996357@nixpkgs.nixlore.dev>
In-Reply-To: <144216@nixpkgs.nixlore.dev>
References: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216#issuecomment-957996357
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just the "status quo" example and then putting `generate` in a binding, right?
It's definitely a step in the right direction, but not that much of a difference.

I would argue that putting everything about the file in a single binding is actually more intuitive, but that just goes to show that "intuitive" is a subjective, ill-defined concept.

What I was actually going for is, considering that we now know how these interfaces are used, we could unify things a bit. I was inspired by this newcomer https://github.com/NixOS/nixpkgs/pull/139075#discussion_r739765668.

>     config.environment.etc."foo.json".source = configFile;

This is nice. We could set `outPath` on the "file" attrset. I'll update my example and proof of concept (in the details section).

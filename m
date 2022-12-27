From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `either` does not propagate suboptions
Date: Tue, 27 Dec 2022 12:59:09 +0000
Message-ID: <207962.c1365883423@nixpkgs.nixlore.dev>
In-Reply-To: <207962@nixpkgs.nixlore.dev>
References: <207962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207962#issuecomment-1365883423
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps recursive types should be defined through an explicit fixpoint? That way the fixpoint combinator can take care of plugging the infinite recursions for this, `description` and future such problems.

`boolTree = types.fix (t: oneOf [ (attrsOf t) bool ])`

`types.fix = tf: lib.fix tf // { description = "recursive type of ${tf (types.null // { description = "the recursive type"; })}"; getSubOptions = ...; }`

Not great, but certainly not terrible.

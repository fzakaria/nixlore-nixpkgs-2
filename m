From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Mon, 08 Aug 2022 23:15:41 +0000
Message-ID: <185327.c1208713790@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#issuecomment-1208713790
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

01:00 am... Fixed in an ugly way @ https://github.com/layus/nixpkgs/commit/624c3df915e5c82cd81c1d94c243c7f7877d7ece

For :one: adding the dependency is not enough. It needs to be restored with a separate command. Also added the corresponding invocation to the fetcher script. This will trigger a rebuild and often require an update to all the dotnet packages.

For :two: I replaced the gradlew wrapper around gradle with a javac+jar invocation. The jar is so damn small and not used unless you compile dafny to Java. Dafny is usually compiled to C#, if compiled at all. It is just one of the various backends. But maybe the only one that is preprocessed into a (semi-)compiled thingy.

![image](https://user-images.githubusercontent.com/632767/183530262-79e80fcf-d7d6-4760-b852-0665086f601c.png)

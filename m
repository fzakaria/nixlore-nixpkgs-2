From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: rectify meta.license
Date: Fri, 22 Jan 2021 23:22:18 +0000
Message-ID: <110539.c765740171@nixpkgs.nixlore.dev>
In-Reply-To: <110539@nixpkgs.nixlore.dev>
References: <110539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110539#issuecomment-765740171
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh... I saw your document and you do point up some interesting things. Yeah, I don't think we have a good standard nowadays to point up licenses when the package itself is a monolith that includes its own dependencies in it. Now that I think of it, some other packages probably have a similar issue, like Babashka (since we distribute the uberjar, not compile from source).

Thank you! By all means, everybody criticize my proposal I invite you to.

> But also, IANAL, if all dependencies are compatible with the license of the project itself so the whole project ends up with the license of the most restrictive license. If some of the licenses is incompatible, well, this is a problem of the project and theoretically you can't use it in a legal way.

I respectfully disagree because my understanding of the rules when it comes to combined works in this context is that you can *link* (for some definition of link) a library under LGPL (respectively classpath exception'd) with a program, and that program is allowed to be anything while the library stays protected. In fact that's the reason the LGPL exists as opposed to the GPL. So different pieces of a project can be covered by different copyleft and non-copyleft licenses.

In other words and using a [source](https://choosealicense.com/licenses/lgpl-3.0/) that's not a court but more authoritative than me:
>  However, a larger work using the licensed work through interfaces provided by the licensed work may be distributed under different terms and without source code for the larger work. 

And to me it seems like the GPL'd pieces of the project (which I enumerated in the doc) are properly isolated from the rest of the project enough so that the combined work does not *need* to be GPL'd thanks to the linking exceptions. It could be GPL'd since Apache is non-copyleft and since your citation seems to indicate that, but it doesn't need to. This is also the apparent position of upstream, so if anything we should reflect that.

> LGPL should be compatible with GPL, and or later should be compatible with later versions, so for the whole GPL part `gpl3Plus` probably is sufficient. BSD, ISC, MIT are all compatible with GPL too. I don't know OFL-1.1 though, but I just assume it is non-copyleft license so should be fine.
> 
> The Apache 2.0 and GPL 3.0 license seems to be compatible (https://www.apache.org/licenses/GPL-compatibility.html), but in one way only. That is, GPL 3.0. So the whole result as a whole should be also licensed as GPL 3.0 I think, and in the end I think the license is `gpl3Plus`.

No disagreement there. OFL covers a font-icon set hybrid according to upstream so again, each piece its license.

> But as I said, IANAL.

same

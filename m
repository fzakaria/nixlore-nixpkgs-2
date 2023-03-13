From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 09:57:07 +0000
Message-ID: <218575.c1465831020@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465831020
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy , @DianaOlympos , this is _exactly_ what I wrote on the issue.
> 
> The build works when _explicitely_ injecting `openssl_1_1` instead of `openssl` in the build. All is fine, I can build Erlang and use it.
> 
> However as an end user I should not have to do this. I will not look for the exact commit of nixpkgs where `ErlangR24` builds fine. I will also not use Erlang 25 or even the latest Erlang 24, as this choice is not mine to make. I realize I wasn't very clear on these subjects, for that I apologize.
> 
> Sorry if I look annoyed, I am grateful for your help.
> 
> Now, maybe I did not understand something here. Isn't `ErlangR24` an alias to a correct build of Erlang 24? What happens if I use `ErlangR24` and override its version? How do you build Erlang in the first place, if the version of `openssl` you are using in the definition is not right?


software is complicated :-), so no hard feelings

> However as an end user I should not have to do this.

because that precise version of erlang is not compatible with that version of openssl, you not going to find a distribution that offers you out of the box experience. 

its possible that some distributions haven't switched to openssl 3, so your precise version of erlang will build and work, its not the case for distributions that have switched

> Isn't ErlangR24 an alias to a correct build of Erlang 24

erlangR24 is usually the latest 24 release, but nixpkgs is a monorepo, so latest version of 24 is tested and build against latest version of everything including openssl. erlang team have introduced support for openssl3 in latest 24 release. this doesn't mean all 24 releases build with openssl 3.

> How do you build Erlang in the first place, if the version of openssl you are using in the definition is not right?

if erlang developers don't support that version of openssl, options is either adopt supported version of openssl, or fix erlang to work with version of openssl you wish


if some of this doesnt make sense, feel free to follow up questions. I think we  all benefit from more knowledge

From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to connect to enterprise network
Date: Tue, 13 Dec 2022 19:44:02 +0000
Message-ID: <193646.c1349597027@nixpkgs.nixlore.dev>
In-Reply-To: <193646@nixpkgs.nixlore.dev>
References: <193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-1349597027
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to dig around myself what the issue actually was and I think it might be a NetworkManager bug, as it is IMPOSSIBLE to set 802-1x.phase1-auth-flags to anything (although in theory you could enable older TLS support with it). Setting it manually in the `.nmconnection` file would just make the file unreadable to NetworkManager. I think we might need their maintainers help.
> 
> Screenshot attachment for proof. ![image](https://user-images.githubusercontent.com/4696350/207401187-76943779-b6b3-46c4-bf45-e45b2326ccdf.png)

The flags to enable legacy TLS versions were commited to the main branch after the release of NetworkManager currently in nixpkgs. It has also not been backported to the 1.40 release series and there are no stable releases with it unless I missed something.

I think the easiest way to solve it for now is just to override the openssl config manually as I [previously showed](https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-1265284955).

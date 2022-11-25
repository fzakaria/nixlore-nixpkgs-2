From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Fri, 25 Nov 2022 20:32:59 +0000
Message-ID: <202592.c1327870478@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1327870478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is expected. Also you need gcc when some dependencies use cgo.



> meta question, why is having a dependency on `kubectl` or any binary dependency confusing, problematic, and difficult to override (seemed easy enough [above](https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326178987))? especially, when this is exactly how it works for linked linked libraries?

Because you need to rebuild the package just to change the kubectl version which is not resource-friendly. 

I am working with ~~multiple~~ a lot kubernetes clusters at my work and requires different kubectl versions for the different versions they are running. If a k8s tool works with all of them at the same time and just needs different kubectl versions in PATH than not having it hardcoded in the wrapper is preferred and makes things easier for us.

Their are other tools which have similar problems like gox or many linters and static analyzers.

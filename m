From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 19:25:39 +0000
Message-ID: <179136.c2187254922@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187254922
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're asserting that your experience matches everyone else's and that the documentation is therefore incorrect, but no-one else has spoken up about it.

Look, I know you are a volunteer, and I am guessing you put work in the `fetch-deps`, but I am not claiming documentation is incorrect. I am claiming `nuget-to-nix` tool is far more superior to `fetch-deps` in practical use, and therefore the `fetch-deps` should be removed from documentation because unlike `nuget-to-nix` it is very confusing thing to use, and why would you want to send people do a confusing thing vs a straightforward thing?

> The advantage is that it's all automated, even identifying and overwriting the file passed for nugetDeps.

I am not quite sure what is more automated vs running `nuget-to-nix`. The latter only needs a temporary directory and creating and removing it is right there in the suggestion.

> but no-one else has spoken up about it.

Half of this thread is about this. See:

> Up, I can't figure out how to get this fetchDeps script…

> Yeah, thats the shortest way to get the fetch-deps script, **if the package isn't part of nixpkgs.**

> This still has the same issue where nugetDeps needs to be defined .... to generate the file to put into nugetDeps 🤦

There's even a facepalm from another frustrated user.

> From what I can tell, just building passthru.fetch-deps doesn't actually generate the file. You must run the script output by that build. Unfortunately, when using this with a flake you can't just run ...
> I only tried nuget-to-nix because the passthru wasn’t working and the script was mentioned in the manual

This is another history of struggle. It even tells that they had the struggle because they tried to use `fetch-deps` because it was what "the manual" (which probably is either the docs thingie or the wiki) told them to do. Same in my case.

On the contrary since you added `nuget-to-nix` comment nobody complained about it. In fact it worked for me with no setup or any prior knowledge of any kind, and seemed to have worked for adamcstephens too.

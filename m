From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 08 May 2022 01:00:58 +0000
Message-ID: <119942.c1120326300@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1120326300
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

> @Ericson2314 do you think there is a substantial increase by using the cycle here? @roberth stats don't show any significant increase, about 0.5%. Is something missing there, maybe because the feature is not user throughout yet? It adds up, of course.

Oh I just mean conceptual cost. We inch towards a situation like NixOS modules where everything can depend on everything else. This is bit an *inch* and so not that worrisome in itself, but we've only added more cycles never removed them so far, so I am nervous :).

@roberth has done a great job of bench-marking and optimizing, so I am not worried so worried about that.

> Sounds good. What format would you suggest?

I put in #172008 since it is definitely out of scope for now :)

@lilyball

What do you mean "*output* version"? If we have a `version` attribute can't `src` depend on it in the normal `self: super: ...` way? I would invert the dataflow and put the `version` on the `src` instead, and do `inherit (self.src) version;`

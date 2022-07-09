From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rabbitmq-java-client: out of date
Date: Sat, 09 Jul 2022 05:44:18 +0000
Message-ID: <169644.c1179484553@nixpkgs.nixlore.dev>
In-Reply-To: <169644@nixpkgs.nixlore.dev>
References: <169644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169644#issuecomment-1179484553
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not use rabbitmq, but I did upgrade this package just to learn how to do a Maven derivation, and **I see no point in doing it**.

I can create the same amqp-client-5.15.0.jar artifact than the one in the download page (same list of classes at least), and that's all there is. A simple packaged library with no entry point for a command line application.

The current, very old, derivation provides a single wrapped script to run some performance test as a binary, alongside the library and all its dependencies packaged together. But the up to date way to run test according to the README is through Maven inside the source directory. So, there is no such script to package in the output. There are no test classes in the output artifact. Just the library.

I'd argue **to remove this derivation**. It has no use. No other package uses it as dependency (it's not something that happens with Java, dependencies are downloaded from Maven repos, otherwise Nix would have to package thousands of new Java packages for dependencies), and it's just a library, no CLI to run.

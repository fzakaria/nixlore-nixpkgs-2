From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Thu, 10 Dec 2020 15:44:58 +0000
Message-ID: <99330.c742603089@nixpkgs.nixlore.dev>
In-Reply-To: <99330@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#issuecomment-742603089
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this more, my issue was that I had set `GRADLE_HOME` incorrectly.

```
# incorrect
export GRADLE_HOME="${pkgs.gradle}";

# correct
export GRADLE_HOME="${pkgs.gradle}/lib/gradle";
```

Also, I think this should probably be set to use JDK15 because with JDK11 it doesn't work in JDK15 projects (probably no project with a JDK version > 11).

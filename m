From: "zmberber" <zmberber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptomator: Cannot mount vault as FUSE volume
Date: Wed, 01 Nov 2023 15:34:39 +0000
Message-ID: <256886.c1789170981@nixpkgs.nixlore.dev>
In-Reply-To: <256886@nixpkgs.nixlore.dev>
References: <256886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256886#issuecomment-1789170981
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for your response!

i hope i am not rude to ask for your help in achieving this myself.

i put the following in my `home.nix`:
```nix
overlays = [
  (final: prev: {
    cryptomator = prev.cryptomator.overrideAttrs (old: {
      src = prev.fetchFromGitHub {
        owner = "cryptomator";
        repo = "cryptomator";
        rev = "1.11.0-beta2";
        hash = "sha256-QYVvu1BrOGoz+gOGXGt3Y08H8ufnHhQDDp1H/MsDC/k=";
      };
    });
  })
];
```
and i also did the `jdk21` overlay.

i get the following error when building:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/1c6xig7pgprxfannqhzrnrh76naz6d87-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
[INFO] Scanning for projects...
[INFO] 
[INFO] --------------------< org.cryptomator:cryptomator >---------------------
[INFO] Building Cryptomator Desktop App 1.11.0
[INFO] --------------------------------[ jar ]---------------------------------
[WARNING] The POM for org.codehaus.mojo:license-maven-plugin:jar:2.2.0 is missing, no dependency information available
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.223 s
[INFO] Finished at: 2023-11-01T15:27:35Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.codehaus.mojo:license-maven-plugin:2.2.0 or one of its dependencies could not be resolved: Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.codehaus.mojo:license-maven-plugin:jar:2.2.0 has not been downloaded from it before. -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException
```
haven't been able to successfully find a solution via search engines...

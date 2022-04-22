From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: 11.0.12+7 -> 11.0.15.+10, 17.0.1+12 -> 17.0.3.+7
Date: Fri, 22 Apr 2022 13:35:07 +0000
Message-ID: <169581.c1106522924@nixpkgs.nixlore.dev>
In-Reply-To: <169581@nixpkgs.nixlore.dev>
References: <169581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169581#issuecomment-1106522924
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried the PoC from https://github.com/NixOS/nixpkgs/issues/169633#issue-1211535140 against this commit and it looks like the vulnerability is fixed:

```
$ cat poc.java
import java.security.*;
class POC {
    public static void main(String args[]) throws Exception {
        KeyPair keyPair = KeyPairGenerator.getInstance("EC").generateKeyPair();
        byte[] blankSignature = new byte[64];
        Signature sig = Signature.getInstance("SHA256WithECDSAInP1363Format");
        sig.initVerify(keyPair.getPublic());
        sig.update("Hello, world!".getBytes());
        boolean validSig = sig.verify(blankSignature);
        if (validSig) {
            System.out.println("Vulnerable to CVE-2022-21449: Blank signature accepted");
        } else {
            System.out.println("Not vulnerable");
        }
    }
}
$ nix-build -A jdk17_headless
/nix/store/365krp3pph0m19qzry6kzh7ipq116yvb-openjdk-headless-17.0.3+7
$ result/bin/javac poc.java
$ result/bin/java POC
Not vulnerable
```

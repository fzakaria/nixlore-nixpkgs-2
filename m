From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: Add sntrup761x25519-sha512 kexAlgo
Date: Mon, 16 May 2022 18:40:25 +0000
Message-ID: <172393.rc874047103@nixpkgs.nixlore.dev>
In-Reply-To: <172393.rc871710537@nixpkgs.nixlore.dev>
References: <172393@nixpkgs.nixlore.dev> <172393.rc871710537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172393#discussion_r874047103
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -301,7 +302,7 @@ in
>            Allowed key exchange algorithms
>            </para>
>            <para>
> -          Defaults to recommended settings from both
> +          Uses the lower bound recommended in both
>            <link xlink:href="https://stribika.github.io/2015/01/04/secure-secure-shell.html" />
>            and
>            <link xlink:href="https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67" />

The [OpenSSH Release Notes](https://www.openssh.com/releasenotes.html) seem clear to me.
 
```
* [ssh(1)](https://man.openbsd.org/ssh.1), [sshd(8)](https://man.openbsd.org/sshd.8): use the hybrid Streamlined NTRU Prime + x25519 key
   exchange method by default ("sntrup761x25519-sha512@openssh.com").
   The NTRU algorithm is believed to resist attacks enabled by future
   quantum computers and is paired with the X25519 ECDH key exchange
   (the previous default) as a backstop against any weaknesses in
   NTRU Prime that may be discovered in the future. The combination
   ensures that the hybrid exchange offers at least as good security
   as the status quo.
```

The idea here is to do a key exchange using both algorithms (ntruprime and x25519) in a way that the key exchange remains secure unless both schemes are compromised. The exact method seems to be to do a [sntru761  key exchange and an elliptic curve key exchange using x25519 and concatenate the results before feeding them to a hash function:
](https://github.com/Sineware/openssh/blob/279261e1ea8150c7c64ab5fe7cb4a4ea17acbb29/kexsntrup4591761x25519.c#L119-L141) (I didn't want to install CVS for the original source feel free to flame me if the original has a different sha256)


 NTRU Prime (not to be confused with NTRU) is one of nine candidates (counting only key encapsulation mechanisms and ignoring signature schemes) for [NISTs current effort to create the next standard](https://csrc.nist.gov/Projects/post-quantum-cryptography/round-3-submissions). This should be fine performance wise too, as structured lattice schemes (Kyber + NTRU + NTRU Prime ... bet I forgot some half of them are lattice) have really good performance.  [Ths benchmark for all nist-pqc candidates on a Cortex M4](https://github.com/mupq/pqm4/blob/master/benchmarks.md ) is the only source I could think of the top of my head. Note: NISTs wanted KEMs (key encapsulation mechanisms) submitted that's why they are called that, but they behave like a key exchange that you can also use for public key encryption. Long story: short the algorithm is used in a way that can only improve security and it is very fast compared to other pqc schemes. This is why it doesn't hurt too much to add an additional key exchange. The picture would be different if the scheme was very slow (SIKE) or the public key would be like a million+ bytes (classic McElice).

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptOpenPGP: init at 1.12
Date: Fri, 24 Jul 2020 14:14:38 +0000
Message-ID: <93599.c663559891@nixpkgs.nixlore.dev>
In-Reply-To: <93599@nixpkgs.nixlore.dev>
References: <93599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93599#issuecomment-663559891
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a look at cpantesters.org, and 9 out of 687 failed the 'serialized public key_id matches secret key_id' test.

https://www.cpantesters.org/cpan/report/7a35d05c-898a-11e5-9891-796e02dd8615 
https://www.cpantesters.org/cpan/report/7e6b66f0-a6d1-11e5-85ab-3f9d8200d99d 
https://www.cpantesters.org/cpan/report/91c4c0a2-0ae5-11e6-829f-59a5aef69d38 
https://www.cpantesters.org/cpan/report/2462e13a-76d7-11e5-8ae4-893dcfe82091 
https://www.cpantesters.org/cpan/report/24059160-7696-11e5-8ae4-893dcfe82091 
https://www.cpantesters.org/cpan/report/a015185e-be36-11e7-9d0d-0732b2fc9795 
https://www.cpantesters.org/cpan/report/b959b60b-7c3f-1014-ad9e-139594f39f87 
https://www.cpantesters.org/cpan/report/d0013826-0271-11e7-a074-e1beba07c9dd 
https://www.cpantesters.org/cpan/report/e8cbc196-4f61-11e6-a1f7-bae35bc2a771 

It would need some more investigation, but I speculate that it could be an encoding issue when the test is comparing the binary values.  Running the test 4713 times resulted in 6 failures.

From t/13-keygen.t
```perl
    # line 29
    is $pub->key->key_id, $sec->key->key_id,
        'public key_id matches secret key_id';

   # line 50
   is $pieces[0]->key_id, $sec->key->key_id,
        'serialized public key_id matches secret key_id';
```

I've added a patch that removes these two tests.

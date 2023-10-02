From: "mirrorwitch" <mirrorwitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg/lolcat-rs
Date: Mon, 02 Oct 2023 06:53:53 +0000
Message-ID: <258479.c1742486263@nixpkgs.nixlore.dev>
In-Reply-To: <258479@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479#issuecomment-1742486263
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By nature, lolcat is human interaction software (I like using it in my shell prompt and motd).  Latency matters for interaction because it produces annoyance; the experimental limit for perception is as low as 2ms, with 10ms response latency getting annoying for gamers, and 100ms for human beings.[1]  With the original ruby lolcat, `sh -c 'echo "hello world" | lolcat` on a 2022 Thinkpad T14s on a fresh NixOS install takes 105ms, making it completely unusable, likely to send the system into trashing, and a significant contributor to global warming.[2]

Having commited to adding cutting-edge 1989 technology to my terminals,[3] I decided to take upon the task of benchmarking various lolcat rust implementations.  To test performance in a slower system as well as compilation outside x86, I used my Raspberry Pi 4 (Armbian).  Because I think for typical lolcat use, latency to repeated operation matters more than throughput, but to also add some heft, I did the following test:

    for i in $(seq 1 500); do cat /usr/share/common-licenses/GPL-3 | $lolcat ; done

(A tad more complicated than that cos some of them need "--force" options when outputing to a nonterminal.)  Results:

    cat:         1.09user 1.39system 0:01.38elapsed 179%CPU (0avgtext+0avgdata 1700maxresident)k
    lolcat-rs:   43.98user 65.34system 1:52.65elapsed 97%CPU (0avgtext+0avgdata 2488maxresident)k
    clolcat:     1.65user 2.46system 0:03.21elapsed 128%CPU (0avgtext+0avgdata 2124maxresident)k
    lcat:        14.46user 7.20system 0:24.29elapsed 89%CPU (0avgtext+0avgdata 2548maxresident)k
    dotacat:     42.52user 7.71system 0:53.40elapsed 94%CPU (0avgtext+0avgdata 3624maxresident)k
    lolcrab:     14.51user 6.79system 0:23.08elapsed 92%CPU (0avgtext+0avgdata 2504maxresident)k
    lolcat:      2.21e+08user 6e+07system 3679230:13.12elapsed 90%CPU (0avgtext+0avgdata 14588maxresident)k)[4]

Somewhat disappointingly to my Rust fangirl ass, not only did lolcat-rs perform poorly, but it seems like no one can even approach clolcat for speed (due to better concurrency?).  In fact it's almost spooky how close clolcat comes to regular cat; I had to triple-check it wasn't turning off colorization due to the pipe.

Another feature to consider in a drop-in replacement is option parity.  Do the options match the original lolcat?

    lolcat-rs    no
    clolcat      partially
    lcat         no
    dotacat      partially
    lolcrab      partially

Other considerations:
 - lcat features better colour spaces and Unicode support.
 - lolcrab forks lcat to add random noise patterns.  It also seems to be the only one to implement the original's animation mode.
 - By downloads and recency on crates.io, lcat wins, lolcrab second.

In conclusion: I'm closing my own PR; I don't think lolcat-rs is worth it when it brings nothing new to the table, and clolcat soundly beats it on every regard as a drop-in replacement.  I'm not sold on dotacat either, to be honest.  There's a good argument to be made for lcat, in my opinion, since it has better colours and compability, and is both popular and active.

1: https://danluu.com/input-lag/
2: for clarity: this is hyperbole for the sake of humour (as is this whole overcommitment to the bit, I don't care about lolcat all that much).
3: 24-bit colour.
4: Actually it was like, 22 minutes.

From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 11 Aug 2024 16:35:25 +0000
Message-ID: <177272.c2282815726@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-2282815726
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all, 

Here are the tests cases, I've though of so far, this matrix needs to be made 3 times to cover for each handlers (`ignore,warn,error`), **in total 39 tests** would be needed for full coverage for **all handlers**, in case I'm missing anything feel free to let me know.

So far, I have almost full coverage on the `error` handler and partial coverage on the `warn` handler.
  
| Problem kinds           | Case 1 | Case 2 | Case 3 | Case 4 | Case 5 | Case 6 | Case 7 | Case 8 | Case 9   | Case 10 | Case 11 | Case 12 | Case 13 |
|--------------------             |------------------|--------|--------------|--------    |--------    |-----------|------------|------------|------------|---------|-----------------|----------------------------|---------------|
| **Removal**             |X|X|X||XX|            |               |         XX |    XX     |     |XX|    (X) 
| **Maintainerless**  |X|X||X|XX|              |   XX        |                |              |XX|XX|   (X)   
| **Deprecated**        |X||X|X|XX| XX       |                |               |     XX     |XX|     |  (X)   

> [!Note]
>Case 12 : is each of the problems alone on their own

Thanks a lot for your help for establishing the ground work for the tests @infinisil

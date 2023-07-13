From: "MartinElvar" <MartinElvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_ls: 0.14.6 -> 0.15.1
Date: Thu, 13 Jul 2023 17:09:54 +0000
Message-ID: <241108.c1634607117@nixpkgs.nixlore.dev>
In-Reply-To: <241108@nixpkgs.nixlore.dev>
References: <241108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241108#issuecomment-1634607117
X-GitHub-Login: MartinElvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @shanesveller, 

Thanks for taking the time to reply to me. I'm not using asdf either, but i guess the log about is only for information. I've tried to force a specfic version of elixir in the `elixir-ls` by doing the following.

```
    packages = with pkgs; [
      ... packages 
    ] ++ (
      let 
       elixir-ls = pkgs.elixir_ls.override {
         elixir = elixir_1_15;
      };
    in [
      elixir-ls
    ]);
``` 
I see that elixir_1_15 is compiled with OTP 25 and not 26, could this be the issue?
Do i somehow need to specify the elixir path for elixir-ls now? Just wondering by the looks of the error `Elixir sources not found (checking in /build/source).`

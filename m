From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allegro5: 5.2.7.0 -> 5.2.8.0
Date: Sat, 05 Nov 2022 20:15:24 +0000
Message-ID: <178907.c1304633782@nixpkgs.nixlore.dev>
In-Reply-To: <178907@nixpkgs.nixlore.dev>
References: <178907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178907#issuecomment-1304633782
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, this example works with apt-installed libraries on Kubuntu 22.04, but it doesn't work with nix-installed libraries (display is NULL):
>
> ```C
> #include <allegro5/allegro5.h>
> #include <allegro5/allegro_font.h>
> #include <unistd.h>
> 
> int main (int argc, char **argv) {
> 
>   al_init();
> 
>   void *display = al_create_display(800, 600);
> 
>   sleep(2);
> 
>   al_destroy_display(display);
>   
>   return 0;
> }
> 
> ```
>
>

This looks like a problem related with OpenGL and nixpkgs in general, not related to this package itself.

Take a look at NixGL.

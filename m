From: "EbonJaeger" <EbonJaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie-desktop crashes when searching in budgie menu
Date: Tue, 25 Apr 2023 15:49:31 +0000
Message-ID: <228142.c1522032302@nixpkgs.nixlore.dev>
In-Reply-To: <228142@nixpkgs.nixlore.dev>
References: <228142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228142#issuecomment-1522032302
X-GitHub-Login: EbonJaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try compiling and running this Vala code on the broken version to see if it also crashes? It should do the same thing as the crashing Budgie code, just without crashing your desktop. If this ends up being a Vala issue, we need a minimal reproduction program to send.
```vala
int matrix_test()
{
  var matrix = new int[5, 5];

  // Initalize the array columns
  for (int i = 0; i < 5; i++)
  {
    matrix[i, 0] = i;
  }
  for (int j = 0; j < 5; j++)
  {
    matrix[0, j] = j;
  }

  // Set stuff to the array
  for (int i = 0; i < 5; i++)
  {
    for (int j = 0; j < 5; j++)
    {
      matrix[i, j] = 10;
    }
  }

  // Return the element at the end of the matrix
  return matrix[4, 4];
}

int main()
{
  var i = matrix_test();
  message("result: %d", i);
  return 0;
}
```
Build and run with (assuming you put it in a file called `main.vala`):
```
valac main.vala
./main
```

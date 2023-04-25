From: "EbonJaeger" <EbonJaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie-desktop crashes when searching in budgie menu
Date: Tue, 25 Apr 2023 16:09:59 +0000
Message-ID: <228142.c1522061572@nixpkgs.nixlore.dev>
In-Reply-To: <228142@nixpkgs.nixlore.dev>
References: <228142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228142#issuecomment-1522061572
X-GitHub-Login: EbonJaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, crap. I was hoping that would crash. Maybe this version when you get back? It's closer to the code in Budgie:
```vala
int matrix_test()
{
  var matrix = new int[5, 5];

  // Initalize the array columns
  for (int i = 0; i < 5; matrix[i, 0] = i++) {}
  for (int j = 0; j < 5; matrix[0, j] = j++) {}

  // Set stuff to the array
  for (int i = 0; i < 5; i++)
  {
    for (int j = 0; j < 5; j++)
    {
      var cost = 10;
      matrix[i, j] = cost;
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
Of those commits, the only one that really looks suspicious to me is https://github.com/GNOME/vala/commit/1851080b245117ac1554949cf13adb86fb4e9a6a at a glance.
